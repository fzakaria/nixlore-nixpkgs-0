From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winboat: init at 0.8.7
Date: Thu, 16 Oct 2025 12:53:53 +0000
Message-ID: <451068.c3410762488@nixpkgs.nixlore.dev>
In-Reply-To: <451068@nixpkgs.nixlore.dev>
References: <451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451068#issuecomment-3410762488
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

things done
- seperated guest server derivation
- use pkgsCross for cross building

setting the `SOURCE_DATE_EPOCH` exhibited finicky behavior with winboat doing a guest server update loop so I've removed setting the BUILD_TIME_STAMP

edit:
- pruned closure by only including dist/resources
- `install` over mkdir + cp for icon
- symlinked to parent directory over recusrive copy
