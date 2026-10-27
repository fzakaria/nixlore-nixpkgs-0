From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: october 2026 releases
Date: Tue, 27 Oct 2026 01:03:38 +0000
Message-ID: <579239.c6431117477@nixpkgs.nixlore.dev>
In-Reply-To: <579239@nixpkgs.nixlore.dev>
References: <579239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579239#issuecomment-6431117477
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing packages are all things that have pinned runtime packages (which should be fixed by using e.g. `combinePackages`), except the godot ones, which are known test failures due to `patchelf` breaking.
