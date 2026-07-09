From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Cosmic stable 1.2.0
Date: Thu, 09 Jul 2026 10:43:28 +0000
Message-ID: <537256.c4924200479@nixpkgs.nixlore.dev>
In-Reply-To: <537256@nixpkgs.nixlore.dev>
References: <537256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537256#issuecomment-4924200479
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-537256-to-release-26.05 origin/release-26.05
cd .worktree/backport-537256-to-release-26.05
git switch --create backport-537256-to-release-26.05
git cherry-pick -x 30caec32393f696dd9cc2981ce35ea28b97c2243 8066817266dcd7ca9a4ca9327f16a451c064ce3f 9f319b5ca4e1122b47b244241c3c0e2b69ed615e f196895b005b2392130418cde03ffe87d601e108 03f41f4018e91929f41aa143188183a3d34c72c0 d0947a7d84f5934f2df38a69890831de0c3b3d9a 93c5f4c1f84d559d2db899960d44bf6929412fa0 3951894c6b517ee88051cb58115f994493fe3079 de8f4e0f7678a09e0908b59eb3bf28f33edf495a fd96783b6d714e31f775d605ebd983afb3ff89f3 025e5c59dfa62be990a4f0fadc55b31490e8afdc 2232f1f0bc7628cf79befff0447666f644e6e33b 1f84826dc82aa6c8b15369c0168e4018e67fb2d0 a103984360d9ad7349f1a9b057c1f8373216278a 961a3685fdd5377480a5d1c97114750e5e86f045 c15b4543567f51ad3b035dbe46e55d4404ad70f3 874ca99b427b3e0ed2c01e19862728c04a76f2fb c4633ba3bfebdc8c30fbccfe201700c9b9638eca 0d2dcf196cd80a7611385d4c306396831d1b8a01 f4e5088ab18ab504b9305c934bc7e16a96e14542 e4d3df1bed3478a352731ed986bd15bc44cb9854 f1da53885758b028be4df8b6a9181333ee2cc6cd 48b1c2eb6c5e30d60984bb68783583c651f90f4c 63b6e26531d6342c65bfaa441360fb12ad4065a7 493726cd8594de091ba2733c870c4f438dc68799 d7955e13316f70de4fa122a5d8d1d2e9d9e5a4e9
```
