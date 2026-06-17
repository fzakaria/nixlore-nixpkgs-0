From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add darwin platform
Date: Wed, 17 Jun 2026 21:10:58 +0000
Message-ID: <532747.c4735515147@nixpkgs.nixlore.dev>
In-Reply-To: <532747@nixpkgs.nixlore.dev>
References: <532747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532747#issuecomment-4735515147
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @magnetophon, much appreciated!

I did test locally on `aarch64-darwin` and was able to record guitar through an audio interface while a backing track was playing along. One issue I ran into was the noticeable latency (> 300ms?) on the guitar track, though I assume (hope) that this has to do with my unrefined ardour setup and not the darwin build or ardour itself.
