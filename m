From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: omnissa-horizon-client
Date: Wed, 20 Aug 2025 06:24:29 +0000
Message-ID: <435078.c3204357754@nixpkgs.nixlore.dev>
In-Reply-To: <435078@nixpkgs.nixlore.dev>
References: <435078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435078#issuecomment-3204357754
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, is this something that changed recently? We [just switched to a patched version of libxml2_13](https://github.com/NixOS/nixpkgs/pull/434426), but that should not be marked as insecure.

However, thanks for bringing to my attention that there was a new release! I was not aware!
