From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add a way to compile integration tests using CARGO_BIN_EXE_<name>
Date: Sun, 14 Sep 2025 17:49:55 +0000
Message-ID: <428140.c3289719726@nixpkgs.nixlore.dev>
In-Reply-To: <428140@nixpkgs.nixlore.dev>
References: <428140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428140#issuecomment-3289719726
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You ask whether I built stuff with my changes before submitting them. I had not indicated that in the pull request template. I have just fixed this omission. However, had you clicked on the "files changed" tab you would see that I even went further and added tests. Had you read the description of the PR and clicked on the link, you would have seen that I have even opened a PR using this in crate2nix, again, with tests. So before posting such a rude comment insinuating I have not done my work as a contributor please do your work as a reviewer.

How can you get so upset because you're told to work through the checklist? That's the least every contributor has to do. I never claimed that you didn't add any tests, and I don't care how you created this pull request. The way you set up this pull request, it wasn't even clear whether you had successfully built it yourself on any platform, which, incidentally, is the least you can expect from a contributor. So, now that you've gone through the checklist, let's take a look at it:
* Already successfully built on the `x86_64-linux` platform. That's probably your home operating system, right? That's fine for now!
* `nixpkgs-review` executed -> that's fine too.
* Tests added. -> That's fine too.
* Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs. -> that's always good.

Looks okay so far. The change is quite extensive, so I'm not sure if it's okay if it hasn't been implemented on the other platforms yet. People with these platforms will have to check that out.
Furthermore, I advise you to read the comments you receive carefully in future and only respond to those that are genuinely criticising you. Just take it down a notch, because I don't need to be shouted at either. You've had this pull request open since 24 July – over a month ago – and I'm the first person to say anything about it. There are people who are much less thick-skinned than I am and would simply close your PR if you approached them like that.

Now that my criticisms have been addressed, I'll approve it for now. Keep up the good work! :smile_cat:
