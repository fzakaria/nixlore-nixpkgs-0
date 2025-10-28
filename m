From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prs: fix sandbox build on darwin, modernize
Date: Tue, 28 Oct 2025 07:18:09 +0000
Message-ID: <456387.c3454954293@nixpkgs.nixlore.dev>
In-Reply-To: <456387@nixpkgs.nixlore.dev>
References: <456387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456387#issuecomment-3454954293
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI failure seems a temporal one `RequestError [HttpError]: Server Error: Sorry, this diff is taking too long to generate.: {"resource":"Comparison","field":"diff","code":"not_available"}`

https://github.com/NixOS/nixpkgs/actions/runs/18867018532/job/53836565391

>url: 'https://api.github.com/repos/NixOS/nixpkgs/compare/release-25.05...670ced1a8751cfa94b4a8b91df50e6454582c63d?per_page=1&page=2',

I'm not sure, why this script compares with release-25.05

=> [Rebased to master](https://github.com/NixOS/nixpkgs/compare/670ced1a8751cfa94b4a8b91df50e6454582c63d..6cddfcadf88a823138527a03e4a85c985642d16f) to rerun the actions. And gets succeeded.
