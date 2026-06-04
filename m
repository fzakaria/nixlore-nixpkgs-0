From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: update to b9503 and use nodejs_latest
Date: Thu, 04 Jun 2026 11:37:13 +0000
Message-ID: <527923.c4621770094@nixpkgs.nixlore.dev>
In-Reply-To: <527923@nixpkgs.nixlore.dev>
References: <527923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527923#issuecomment-4621770094
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also can you explain to me why we need to manually put in node 26? We didn't used to need this?

I'm concerned that if we need more updates to node it'll require another update. Doesn't the current system already bundle node somewhere? If so, isn't it easier to just update that?
