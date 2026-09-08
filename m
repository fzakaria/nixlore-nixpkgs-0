From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-c8y-cli: init at 2.56.0
Date: Tue, 08 Sep 2026 12:22:45 +0000
Message-ID: <560884.c5585060337@nixpkgs.nixlore.dev>
In-Reply-To: <560884@nixpkgs.nixlore.dev>
References: <560884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560884#issuecomment-5585060337
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i also added a small guard against cmd/gen-docs being built on cross builds, since postInstall will be empty there.
