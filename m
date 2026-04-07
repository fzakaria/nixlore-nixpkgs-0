From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovito: add wrapGAppsHook3 to nativeBuildInputs
Date: Tue, 07 Apr 2026 02:52:26 +0000
Message-ID: <507382.c4196175372@nixpkgs.nixlore.dev>
In-Reply-To: <507382@nixpkgs.nixlore.dev>
References: <507382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507382#issuecomment-4196175372
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ginsanches. This looks pretty good to me with @chillcicada suggestion for the recommend way to handle double wrapped apps. I guess the one outstanding question would be the very recent work in #507455 that would appear to make this not required any more.

@ilkecan, what are you thought on this. Do you think we should hold back on this one as #507455 is likely to be merged in the very near future, or would it make sense to go ahead with this for now and then undo it later once/if #507455 is merged (where it was suggested that such a follow up should take place after merger)?

Thanks!
