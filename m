From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.av: 17.0.1 -> 19.0.1
Date: Thu, 08 Oct 2026 08:47:49 +0000
Message-ID: <571616.c6056215164@nixpkgs.nixlore.dev>
In-Reply-To: <571616@nixpkgs.nixlore.dev>
References: <571616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571616#issuecomment-6056215164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we have to introduce av_19 and overlay it into the home-assistant package set. Looked e.g. at daft, and they pin 17 and there is API breakage.
