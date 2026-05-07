From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Thu, 07 May 2026 09:09:24 +0000
Message-ID: <477760.rc3200230209@nixpkgs.nixlore.dev>
In-Reply-To: <477760.rc3195321330@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.rc3195321330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3200230209
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/default.nix b/pkgs/test/eval/default.nix

How about each test taking the form:
```nix
{
    name = "Assertion name (defaults to attrname?)";
    expr = null; # The expression under test
    exitCode = 0; # Expected exit code
    stdout = [
	# Grep regexes expected for stdout
    ];
    stderr = [
	# Grep regexes expected for stderr
    ];
}
```
