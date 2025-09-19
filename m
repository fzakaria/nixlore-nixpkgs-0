From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: unmute ldconfig
Date: Fri, 19 Sep 2025 22:23:02 +0000
Message-ID: <442783.c3314015664@nixpkgs.nixlore.dev>
In-Reply-To: <442783@nixpkgs.nixlore.dev>
References: <442783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442783#issuecomment-3314015664
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble tracking what _actually_ was wrong with your configuration, @ju1m. 

1. What is your machine?
2. What did you do to resolve your actual issue?

The snippet you mention about a glibc bug dates to https://github.com/NixOS/nixpkgs/pull/184842, which then references the discussion in https://github.com/NixOS/nixpkgs/issues/148483. The glibc bug isn't referenced directly anywhere that I can find, making this archeology pretty hard.

Is this a workaround that needs to just be removed?
