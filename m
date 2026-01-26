From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet: plugs not packaged with the server
Date: Mon, 26 Jan 2026 19:57:44 +0000
Message-ID: <483982.c3801472528@nixpkgs.nixlore.dev>
In-Reply-To: <483982@nixpkgs.nixlore.dev>
References: <483982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483982#issuecomment-3801472528
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check the permissions of the data directory, it should match with the user executing silverbullet. In the fresh install if you only used the `enable` option both user and group would be `silverbullet`. The errors that you pasted on discourse look like permission errors.

Regarding the frontend cache, try to navigate in incognito and if that solves it just clear browser cache for the ip/domain of silverbullet.
