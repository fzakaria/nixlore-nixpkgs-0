From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: git 2.51.2 -> 2.52.0
Date: Wed, 26 Nov 2025 11:03:33 +0000
Message-ID: <465178.c3580790826@nixpkgs.nixlore.dev>
In-Reply-To: <465178@nixpkgs.nixlore.dev>
References: <465178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465178#issuecomment-3580790826
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just had a quick attempt at this. One test is currently failing, and will need some change akin to https://github.com/gitster/git/commit/c4cf8caadd407d8b1eafec38b3dfc1f77f61cc19 adding `gui--askyesno` to the list of executables that don't pass the t1517-outside-repo.sh test.

I know there has been some discussion on the Git mailing list about whether there's a better approach to this test when running tests against an installed Git package (as Nixpkgs does) rather than against built-but-not-yet-installed executables (as essentially everyone else does, hence us being the people who hit these problems). I'm not fully up-to-date on those discussions, though, and I don't expect to be able to catch up for at least a week or so.

In the meantime, please don't let my good intentions prevent anyone else making the necessary patches / submitting them upstream / reviewing the current best practices for running this test / &c &c.
