From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 31.7.2 -> 31.9.0
Date: Thu, 19 Nov 2026 23:46:19 +0000
Message-ID: <589076.c7025461952@nixpkgs.nixlore.dev>
In-Reply-To: <589076@nixpkgs.nixlore.dev>
References: <589076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589076#issuecomment-7025461952
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merged in #587465

Apologies for not mentioning it earlier, I was thinking about the different approaches we used to add the dependency (and which duplicate PR to close).

I know that PR was a little round-a-about, however I believe it avoids confusing dependencies. As in, let us say that I override the dependencies of `libass` to use an earlier version (only for `libass`). However, this package would ignore that, since it's declared explicitly. This is the same issue we run into `ffmpeg` and it's codecs (which we should probably fix, although it's more complicated than `libass`
