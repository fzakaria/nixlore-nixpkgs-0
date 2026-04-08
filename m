From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Wed, 08 Apr 2026 13:42:40 +0000
Message-ID: <506952.c4206681212@nixpkgs.nixlore.dev>
In-Reply-To: <506952@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#issuecomment-4206681212
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like so. There are also [some checks](https://github.com/ggml-org/llama.cpp/blob/3ba12fed0a50af94bd9cfdea6f0b59e5aba8ed4a/tools/server/webui/vite.config.ts#L72-L78) that might skip copying it. Not sure if it ever happens though.
