From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing configuration profile option for FRR
Date: Mon, 21 Jul 2025 09:07:51 +0000
Message-ID: <426912.c3095821578@nixpkgs.nixlore.dev>
In-Reply-To: <426912@nixpkgs.nixlore.dev>
References: <426912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426912#issuecomment-3095821578
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you can already use something like `services.frr.ospfd.extraOptions = [ "-F traditional" ]`, but you would have to repeat this for all daemons.
