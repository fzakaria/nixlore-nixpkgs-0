From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Write some documentation about when to not make excessive/bunch required & aim for minimal nitpick's for new contributors while reviewing as it causes more harm.
Date: Sat, 21 Feb 2026 17:54:38 +0000
Message-ID: <492829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492829
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs is know for it's nitpicky comments against prs, however I have recently been seeing people been doing nixpkgs nitpicks in new contributor pr's. However I was told off by [multiple people for not knowing](https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$gT_oLDB_wTngF8dfsY5tuk6uEUAkH4rVhyoZm0i62w0?via=nixos.org&via=matrix.org&via=tchncs.de) because it wasn't written down. This is time this changes this issue fixes it so that it's written somewhere in the https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-review-pull-requests that state some documentation what seems excessive/bunch/common nitpicks that already are created as an issue in nixpkgs-vet, could be done in another pr/not mentioned in the pr of the new contributor.

A common blog that I will mention here: https://blog.danlew.net/2021/02/23/stop-nitpicking-in-code-reviews/ at a few lines it states this: 
```
Imagine: you start a pull request and the first reviewer points out a dozen nits. 
Your natural response will not be zen-like acceptance; it will be to get upset. 
All you want is to merge this code, but some jerk is making you jump through dumb hoops to do so first. 
Suppose, now, that you fix the nitpicks and send it back for review, only to get blocked again because the reviewer noticed a few more nitpicks. 
Argh!
```
But adding to this blog even if the user bended their head over their heels and applied the nitpicks, the nitpick that have a possibility that they run into an error that is difficult to debug from a beginner perspective. An example of this is like `error: expected a set but found a function: «lambda @ «string»:1:23»`.

Prior art prs that made this issue awise: 
- https://github.com/NixOS/nixpkgs/pull/487828
- https://github.com/NixOS/nixpkgs/pull/490084

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492829
