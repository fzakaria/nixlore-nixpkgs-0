From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: Add web ui
Date: Thu, 10 Dec 2026 21:36:09 +0000
Message-ID: <594938.c7601292483@nixpkgs.nixlore.dev>
In-Reply-To: <594938@nixpkgs.nixlore.dev>
References: <594938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594938#issuecomment-7601292483
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg Sorry for late reply.   Im not entirely against thi idea but there are pros and cons here.

Tldr on uppstream as i see it the webui is almost a seperate project but with optional embedability in sdcpp. 

The main reasons against  bundling is:
- Optional and kinda seperate in uppstream. 
- Larger package (bad when used as a dependency in other applications that wont use the webui)

Main pro is easier usage of sdcpp-server. 

I think this boils down to if we think it will be useful enough to accept larger package and more maintenance.

Are you willing to maintain this?  
Code diff looks ok to me, but would maybe consider making it easier to disable the webui somehow.
