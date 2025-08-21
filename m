From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.commasemi-nvim: init at 2025-03-06
Date: Thu, 21 Aug 2025 20:24:45 +0000
Message-ID: <435518.c3211973372@nixpkgs.nixlore.dev>
In-Reply-To: <435518@nixpkgs.nixlore.dev>
References: <435518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435518#issuecomment-3211973372
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that the "first time contribution" label keeps popping up is because your commits can't be associated with your account. When you click in the [commits list](https://github.com/NixOS/nixpkgs/pull/435518/commits) of this PR, you will see a gray name for your commit - but there is no way to _click on it to get to your account_. Your commit and your account are not connected.
>
> That's because you need to set up `git` in a way that it uses one of the email addresses associated with your GitHub account. If you don't want to use your real email that's fine, there is also a noreply GitHub email that you can use for that purpose.
>
> As soon as you give GitHub a chance to know it's you, you will be recognized and your contributions will count.

This is great feedback, I recently changed my commit email in my nixos configuration to update the email but forgot to let github know. Thanks for pointing that out! Any chance you can confirm that it is linked now? I'm pretty sure it is but I forgot to check what it looked like before I added the email to github.

------------------------------------

This brings a question: When running the vim-plugins-updater to add a generated plugin the commit that is automatically made lists the author as `"Maxwell Rupp" <"gig@gignsky.com">` (email changed after this PR) rather than what is normally commit when I push due to my global git config which would be `Maxwell Rupp <gig@gignsky.com>` (without the extra quotes). [refer to this PR's sole commit](https://github.com/NixOS/nixpkgs/pull/433412/commits/20d6c8181319fd74345f728536329def98593e5f)

I imagine this is unintended? And might lead to similar issues with the contributor not being properly tracked.

I tried digging into the python script to see if I could figure out what was causing it but it seems that the script uses GitPython for the actual committing and I didn't have enough time to dive that deep into the situation, particularly because I wasn't sure if this is actually a bug, if it is the intended function, or if I simply have something wrong with my git configuration.

If this is unintended I'll happily open up an issue and add it to my backlog of things to do?
