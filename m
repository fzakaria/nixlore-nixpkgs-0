From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Fri, 12 Dec 2025 16:44:13 +0000
Message-ID: <469788.c3647328928@nixpkgs.nixlore.dev>
In-Reply-To: <469788@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#issuecomment-3647328928
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the change of test exposure, what is your use-case to run all tests for all versions?

@rorosen Changed the code to instead expose a .all attr next to the existing tests, should be a good compromise.
