From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyside6: Add numpy support
Date: Mon, 09 Feb 2026 23:45:30 +0000
Message-ID: <488767.c3874477276@nixpkgs.nixlore.dev>
In-Reply-To: <488767@nixpkgs.nixlore.dev>
References: <488767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488767#issuecomment-3874477276
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of introducing two new attributes in the python3Packages set that are prone to cause pyenv collisions. Is there a reason numpy cannot be enabled by default?
