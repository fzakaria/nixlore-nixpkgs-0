From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypothesis-jsonschema: init at 0.23.1
Date: Wed, 18 Feb 2026 20:34:36 +0000
Message-ID: <478136.rc2824333474@nixpkgs.nixlore.dev>
In-Reply-To: <478136.patch.6476fcee9432@nixpkgs.nixlore.dev>
References: <478136@nixpkgs.nixlore.dev> <478136.patch.6476fcee9432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478136#discussion_r2824333474
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis-jsonschema/default.nix b/pkgs/development/python-modules/hypothesis-jsonschema/default.nix

I think it should be `disabledTestPaths`
```suggestion
  disabledTestPaths = [
```
