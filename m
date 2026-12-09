From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove versioned wtforms from Python libraries
Date: Wed, 09 Dec 2026 13:10:36 +0000
Message-ID: <588387.c7552091574@nixpkgs.nixlore.dev>
In-Reply-To: <588387@nixpkgs.nixlore.dev>
References: <588387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588387#issuecomment-7552091574
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was referring to 98c11952aecda88e5865a7112b7b4a52a10d6bff which caused downstream packages to fail. https://github.com/NixOS/nixpkgs/pull/581494 introduced the new wtforms 3.3 version but kept the old one around (which I agree is not best practice). That way e.g. `flask-wtf` could still build. 
I understand there is breakage in master, but maybe we should have invested more time in containing the fallout, especially in the python ecosystem. 
I'll try to add some fixes in your pr #578423
