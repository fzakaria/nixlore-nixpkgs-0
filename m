From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Thu, 04 Jun 2026 09:51:16 +0000
Message-ID: <526560.r4426682617@nixpkgs.nixlore.dev>
In-Reply-To: <526560@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#pullrequestreview-4426682617
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, sorry it took me a minute to get to this. I'm against vendoring the enterprise edition in nixpkgs. 

```
All files that include a header specifying they are licensed under the
  "Fossorial Commercial License" are governed by the Fossorial Commercial
  License terms. The specific terms applicable to each customer depend on the
  commercial license tier agreed upon in writing with Fossorial, Inc.
  Unauthorized use, copying, modification, or distribution is strictly
  prohibited.
```
It would need to be marked unfree, since it depends on external conditions to be distributed. I have considered dropping maintaining pangolin because of this license change, but have decided to sit it out while they are still the best option for open source selfhosted tunnels. 

That said, I am not opposed to making this easier for end users to override if they want to use the enterprise edition. 

Thank you for the PR, sorry to shoot you down.
