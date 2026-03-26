From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 5.0.1 -> 5.1.0
Date: Thu, 26 Mar 2026 16:48:30 +0000
Message-ID: <502842.c4136551018@nixpkgs.nixlore.dev>
In-Reply-To: <502842@nixpkgs.nixlore.dev>
References: <502842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502842#issuecomment-4136551018
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Were you able to perform an HIP (non-RT) Cycles GPU render? It segfaults for me, but it also segfaults on 5.0.1 so… 

Blender HIP RT has been broken for a while in Nixpkgs (it can’t properly detect that it’s supported).
