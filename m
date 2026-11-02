From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: fix freeze on startup
Date: Mon, 02 Nov 2026 10:01:55 +0000
Message-ID: <580784.r5734844988@nixpkgs.nixlore.dev>
In-Reply-To: <580784@nixpkgs.nixlore.dev>
References: <580784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580784#pullrequestreview-5734844988
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need all of these plugins? Seems like extra dependency hell for fixing the original issue
Maybe we only need gst-plugins-base and gst-plugins-good
