From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Wed, 15 Oct 2025 18:43:29 +0000
Message-ID: <449198.c3407795052@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3407795052
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some investigation. There hasn't been a bump to sway between those commits I posted (I think), but wlroots has been bumped from 0.19.0 to 0.19.1, which seems to be the cause of the issue, see here https://github.com/swaywm/sway/issues/8896 . There is a fix [here](https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/5134) that I'll try to apply, and see if it fixes my issue :)
