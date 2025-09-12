From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve (failure to build tbb)
Date: Fri, 12 Sep 2025 19:54:48 +0000
Message-ID: <442409.c3286645629@nixpkgs.nixlore.dev>
In-Reply-To: <442409@nixpkgs.nixlore.dev>
References: <442409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442409#issuecomment-3286645629
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only applied the patch to tbb_2021 and tbb_2022, not 2020 because that one didn't cross compile. I can build `/nix/store/4xhziip9kpgmqchf9ykap8dd85kf58s2-tbb-2020.3.3.drv` for x86_64-linux on my machine. The full log would be useful

I've disabled davinci, upgraded to last unstable, then rebuilt with davinci to see if I could send you the log (and in the meantime I've realized that old log builds are still accessible), and it completed the build regularly.

Anyway, I've recovered the log for that failed build, see attachment (just in case somebody else steps on the same condition I've encountered, be it for davinci or anything else uses tbb). Once understood what happened and its scope, feel free to close the issue.

[tbb_notbuilding.log](https://github.com/user-attachments/files/22304867/tbb_notbuilding.log)
