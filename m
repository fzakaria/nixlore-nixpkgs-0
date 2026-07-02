From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plan for merging coqPackages and rocqPackages.
Date: Thu, 02 Jul 2026 14:19:58 +0000
Message-ID: <537813.c4866761580@nixpkgs.nixlore.dev>
In-Reply-To: <537813@nixpkgs.nixlore.dev>
References: <537813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537813#issuecomment-4866761580
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i strongly agree with this. also i feel like there's the need of cleaning up meta-fetch logic that's used by both coq scope and rocq scope (though this will cause pretty big change in coq-nix-toolbox

Maybe in the newly merged scope, we can try and experiment by-name discoveries of packages

ref https://github.com/NixOS/nixpkgs/issues/436776
