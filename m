From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: segmentation fault
Date: Mon, 13 Jul 2026 01:01:38 +0000
Message-ID: <541216.c4953535993@nixpkgs.nixlore.dev>
In-Reply-To: <541216@nixpkgs.nixlore.dev>
References: <541216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541216#issuecomment-4953535993
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the store path of `nodejs` you get? At both your commit and the latest commit on 26.05 (74cc63f702f7d60a557e152a57b40fb1fd0f72ac and 74258951b6f86d69cc7c08b1860ec5e391384f59), also on x86_64-linux, I get `/nix/store/zvj0hl7rhh0ccr5vkcg3ijs3xm3sgyac-nodejs-24.16.0/bin/node`, which succeeds when run.
