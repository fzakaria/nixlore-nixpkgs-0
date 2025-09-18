From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test `nixosTests.podman`: sleep: command not found
Date: Thu, 18 Sep 2025 08:08:53 +0000
Message-ID: <443423.c3306027546@nixpkgs.nixlore.dev>
In-Reply-To: <443423@nixpkgs.nixlore.dev>
References: <443423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443423#issuecomment-3306027546
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's just the output of `systemctl is-active`, so it's working as intended. The service can be "fixed" by adding a`> /dev/null`, but that should be up to upstream.
