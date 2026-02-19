From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: zlib: switch to CMake
Date: Thu, 19 Feb 2026 20:41:05 +0000
Message-ID: <491862.c3929854767@nixpkgs.nixlore.dev>
In-Reply-To: <491862@nixpkgs.nixlore.dev>
References: <491862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491862#issuecomment-3929854767
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. At present I am encountering an issue with recursive dependencies in Darwin platforms. On them, somehow the cmakeMinimal has a transitive dependency on zlib.
