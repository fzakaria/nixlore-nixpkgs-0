From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.11.0 -> 0.11.3
Date: Wed, 06 Aug 2025 14:03:33 +0000
Message-ID: <431380.c3160316719@nixpkgs.nixlore.dev>
In-Reply-To: <431380@nixpkgs.nixlore.dev>
References: <431380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431380#issuecomment-3160316719
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also this was merged, without review and without any testing done.

I built on linux with CUDA. I merged because it was strictly better than what was previously on master (broken because upstream force pushed the tag). I know the process is not ideal, but we won't be in this situation if upstream did not force pushed and introduce new bugs into subsequent releases. Hopefully they will release another version soon.
