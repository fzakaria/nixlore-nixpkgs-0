From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/llama-cpp: add multi-instance support
Date: Fri, 27 Mar 2026 11:34:41 +0000
Message-ID: <488117.c4141971918@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117#issuecomment-4141971918
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to integrate https://github.com/mostlygeek/llama-swap instead?

That seems like a cleaner way to get multi GPU support dynamically.

I used a AMD 395 for my server and it would be nice to not have the models loaded all the time, I presume other users would also prefer not to have all the memory used up all the time.

This configuration would be nice the GPUs and system memory is a dedicated LLM server, but I presume that is not the case for most users?
