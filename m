From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbz: wrap pactl and pw-metadata into PATH
Date: Thu, 21 May 2026 03:28:43 +0000
Message-ID: <522039.r4333744931@nixpkgs.nixlore.dev>
In-Reply-To: <522039@nixpkgs.nixlore.dev>
References: <522039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522039#pullrequestreview-4333744931
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you! Tested and it works. My QBZ used ALSA all the time and so I didn't notice. It seems weird that they are relying on the CLI commands though. I would guess there are APIs as well.

However, your patch looks good to me. Could you change your author name and email address to something more appropriate in your git settings though? I'm not sure if the NixOS project has policies about this, so this is just me being picky.

Reviewed-by: felixsinger <felixsinger@users.noreply.github.com>
