From: "amerocu" <amerocu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.locust: fix locust and locust.webui builds
Date: Fri, 19 Sep 2025 10:57:58 +0000
Message-ID: <441374.c3311747701@nixpkgs.nixlore.dev>
In-Reply-To: <441374@nixpkgs.nixlore.dev>
References: <441374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374#issuecomment-3311747701
X-GitHub-Login: amerocu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that with the `preBuild` hook change now the following things work
- reports 
- web UI  
- reports from the web UI 

Thanks
