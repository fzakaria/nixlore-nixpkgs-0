From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Fri, 16 Jan 2026 01:23:22 +0000
Message-ID: <476455.c3757641635@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3757641635
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've devendored all of the dependencies which are possible, and added documentation for the status of each dependency by tracy version with notes on strategies used and reasons for leaving some of them vendored.

The UI scaling issue I saw on Mac for 0.13.1 isn't related to this and I've submitted a PR upstream for that.

I think this is ready to go, pending any additional changes reviewers would like to see.

@nagisa with all the major changes to this I think I've volunteered myself to help keep this maintained if you want.
