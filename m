From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 17:18:40 +0000
Message-ID: <581925.rc4528111349@nixpkgs.nixlore.dev>
In-Reply-To: <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.patch.4d4b4f706354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4528111349
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/pubspec.lock.json b/pkgs/by-name/tr/trios/pubspec.lock.json

Question: Vendoring our own lockfiles is not ideal. Do we have to vendor this one? It might be a valid case here, but the ideal approach is to use the upstream one and maybe patch one or two deps in the phases before the build.
