From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PACKAGENAME: COSMIC Desktop 1.12.0 has issues after updating from 1.11.0
Date: Thu, 10 Dec 2026 19:44:07 +0000
Message-ID: <600424.c7598274042@nixpkgs.nixlore.dev>
In-Reply-To: <600424@nixpkgs.nixlore.dev>
References: <600424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600424#issuecomment-7598274042
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I found the issue, at first I thought it was related to cosmic-settings, but after looking into the bundle files they are pointing to /usr/share, so the package now patches that, now it will probably be fixed
