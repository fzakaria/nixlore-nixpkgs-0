From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 04 Aug 2026 13:56:17 +0000
Message-ID: <498040.c5180067133@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5180067133
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vllm and pkgsRocm.vllm build. But python313Packages.vllm does not. IDK if that is something we need to support, maybe it is easy to fix? Or maybe we can just mark as broken?

Fixed this specific breakage by droping +cpu suffix, but will check later if cpu build actually works
