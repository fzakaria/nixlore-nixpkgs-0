From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fails to run install script when having xen enabled
Date: Tue, 09 Sep 2025 16:24:58 +0000
Message-ID: <441473.c3271437026@nixpkgs.nixlore.dev>
In-Reply-To: <441473@nixpkgs.nixlore.dev>
References: <441473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441473#issuecomment-3271437026
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we know what's causing the issue, it's just one undefined function. 

Expecting a PR from the xen team (fixing this not reverting).
