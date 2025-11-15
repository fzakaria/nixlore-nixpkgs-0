From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan: fix build for ffmpeg 8
Date: Sat, 15 Nov 2025 05:44:04 +0000
Message-ID: <461616.c3536044883@nixpkgs.nixlore.dev>
In-Reply-To: <461616@nixpkgs.nixlore.dev>
References: <461616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461616#issuecomment-3536044883
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If desired, I have a patch that at least builds locally but I am not familiar enough with this tool to adequately test it.
> 
> FYI there already is a patch in latest Arcan to fix the build with ffmpeg 8, in case you wanted to cherry-pick it instead.

Really? could you please paste the link to the patch? because I can't find it and as far as I can see, upstream [still uses the deprecated function](https://github.com/letoram/arcan/blob/b69100dc41ef7785522c19e5a743005fd70f53da/src/frameserver/encode/default/encode_presets.c#L66).
