From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Fri, 19 Sep 2025 20:52:01 +0000
Message-ID: <444420.c3313772093@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3313772093
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I think it is unfortunate in general that `callPackage`/`.override` couple intentional public API in terms of flags and selected dependencies that expect injection with a “hook into any dependency in ways that are coupled to the implementation details of the derivation” interface that is more like `.overrideAttrs`‐style monkey‐patching. Both are useful, but it should be clear which one you are using (and we should continue working to remove use of the latter from Nixpkgs itself). But I don’t think changing something as fundamental as that is in scope for this.)
