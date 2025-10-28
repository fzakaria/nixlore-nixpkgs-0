From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Grayjay: 10 -> 12
Date: Tue, 28 Oct 2025 09:06:27 +0000
Message-ID: <455964.c3455322914@nixpkgs.nixlore.dev>
In-Reply-To: <455964@nixpkgs.nixlore.dev>
References: <455964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455964#issuecomment-3455322914
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Supermarcel10 The version code shown is actually the C# Assembly version they compiled Grayjay with, so the version code 4 you are seeing is correct. Albeit it's a bit confusing... But it's an upstream error, I think they either intend on versioning their assembly differently. Or they just keep forgetting to update it.

It annoys me too, so I've made a patchfile I just apply to grayjay in an overlay to fix it on my machine.

https://github.com/Kruziikrel13/NixOS/blob/master/system/nix/versionFix.patch
