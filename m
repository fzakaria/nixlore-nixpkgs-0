From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: allow rusticl zink to find libvulkan
Date: Mon, 09 Feb 2026 12:01:17 +0000
Message-ID: <488702.c3871307877@nixpkgs.nixlore.dev>
In-Reply-To: <488702@nixpkgs.nixlore.dev>
References: <488702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488702#issuecomment-3871307877
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't do that because that pulls in the entire opencl closure into base Mesa.
