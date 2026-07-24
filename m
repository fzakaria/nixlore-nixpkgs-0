From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Fri, 24 Jul 2026 22:00:51 +0000
Message-ID: <532071.c5074834102@nixpkgs.nixlore.dev>
In-Reply-To: <532071@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#issuecomment-5074834102
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi! as far as i understood this solution should work with every env variable, right? Correct me if I'm wrong. I need this to work because of OIDC env variables.
> 
> https://homebox.software/en/quick-start/configure/oidc/

@superredstone Hey yes that was my intent. Put your env var paths in the secrets property and they should be put into LoadCredential and exported as env vars. If you try it out and it doesn't work lmk!
