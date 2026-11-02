From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: disable tests for now
Date: Mon, 02 Nov 2026 15:02:05 +0000
Message-ID: <582069.c6580421804@nixpkgs.nixlore.dev>
In-Reply-To: <582069@nixpkgs.nixlore.dev>
References: <582069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582069#issuecomment-6580421804
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > After this PR was opened, [Paul Eggert himself](https://lists.iana.org/hyperkitty/users/382806b331e54fbdbc5c145b4565e10f/) suggests using the release timestamp for testing when it comes to situations like this and no downstream changes have been made.
> 
> Paul also attached a patch with a fix, see here: https://lists.iana.org/hyperkitty/list/tz@iana.org/message/WCIAEEDCPA5HT3LLJK6YQ6FH7ND5ORIK/attachment/2/0001-Revert-zonenow.tab-to-2026a-mostly.patch IIUC the patch would be the best solution here.

The patch just includes the fix for this particular issue and will be released in the next version of tzdata anyway, but it doesn't mitigate against future instances of this issue which may happen as more regions move to abolish DST or keep it forever.
