From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-statsmodels: init at 1.3.13
Date: Wed, 23 Sep 2026 09:11:12 +0000
Message-ID: <495154.c5792140726@nixpkgs.nixlore.dev>
In-Reply-To: <495154@nixpkgs.nixlore.dev>
References: <495154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495154#issuecomment-5792140726
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Maven dependencies kept drifting, and got some help from Claude Sonnet 5 to figure it out. Using a patch, those dependencies are now locked to specific versions, which should avoid further issues down the line.
