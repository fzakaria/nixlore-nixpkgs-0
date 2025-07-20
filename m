From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move throws to aliases
Date: Sun, 20 Jul 2025 09:52:09 +0000
Message-ID: <426639.c3094404811@nixpkgs.nixlore.dev>
In-Reply-To: <426639@nixpkgs.nixlore.dev>
References: <426639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426639#issuecomment-3094404811
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for dropping older magma, but the throw message should read something like `magma 2.6.2 has been removed. use the latest magma package.` instead - mentioning ROcm in throw is confusing especially if building with CUDA
