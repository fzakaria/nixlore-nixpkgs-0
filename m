From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Thu, 02 Jul 2026 13:41:11 +0000
Message-ID: <537536.r4617958755@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#pullrequestreview-4617958755
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey-hey! I know this is marked as a draft, but wanted to give a heads-up that the motivation behind the approach taken is not unquestionable: the "one big FOD" approach can be seen as a major source of pain in e.g. rust/go/javascript package sets, so I'm not sure we want to reproduce it with CMake which, unlike the others, actually maps very naturally into the Nixpkgs model...

I'll abstain from commenting on the complexity of the implementation since this is not marked as ready for review, but I believe you're right that the CMake part, if you choose to pursue it further, deserves a separate PR and a review by cmake and stdenv maintainers
