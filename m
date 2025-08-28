From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Thu, 28 Aug 2025 08:10:30 +0000
Message-ID: <434941.c3232417747@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#issuecomment-3232417747
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres, you added the `noGui` flag in c4e48ded591c380c3c5b9b15077fe31263c0870a; I’d appreciate your input on how to handle it.

The last commit here b20c6205719cf3d608947f6d15271641be559988 drops it when defining the default value of `withXwidgets`, which makes sense from the logic point of view, but I’m not sure if you intended `noGui` as a way to future-proof for the possibility of the appearance of other graphical backends.

Thanks in advance!
