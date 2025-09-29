From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Mon, 29 Sep 2025 18:41:15 +0000
Message-ID: <437073.c3348565687@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#issuecomment-3348565687
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![](https://private-user-images.githubusercontent.com/174749595/489104530-705c773b-2949-4b0d-ac1e-5960b83e28d0.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTkxNTk3ODgsIm5iZiI6MTc1OTE1OTQ4OCwicGF0aCI6Ii8xNzQ3NDk1OTUvNDg5MTA0NTMwLTcwNWM3NzNiLTI5NDktNGIwZC1hYzFlLTU5NjBiODNlMjhkMC5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjUwOTI5JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI1MDkyOVQxNTI0NDhaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT00YTU3MjJiZTA3M2U4YTA1MDhhNDk3ZmE1MWMzOTk0ODgyYWY3MGM1NjgzYmVjNDA4NDE3NDI1NzEzYmMyMzJiJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.dCEgeNLaTf94iaWPhKXYrxLXQuM0fnJ7TOqrbn-RKE4)

this needs to look like:

`/plugins-local/src/github.com/<plugin owner>/<output of git clone github.com/<plugin owner>/<plugin name>`

it currently looks like:
`/plugins-storage/sources/gop-2997332997/src/github.com/fosrl/badger`
https://community.traefik.io/t/how-to-install-run-plugin-from-file-offline/23597/2
