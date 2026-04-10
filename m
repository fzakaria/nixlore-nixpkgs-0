From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: Switch alias nomad_1_10 -> nomad_1_11
Date: Fri, 10 Apr 2026 15:21:23 +0000
Message-ID: <508632.c4224802538@nixpkgs.nixlore.dev>
In-Reply-To: <508632@nixpkgs.nixlore.dev>
References: <508632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508632#issuecomment-4224802538
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check fails:

> [PR / Build / x86_64-linux: shell, docs, lib, tarball (pull_request_target)](https://github.com/NixOS/nixpkgs/actions/runs/24250013972/job/70806594747?pr=508632) Failing after 3m
```
retrying in 2297 ms (attempt 4/5)

error: unable to download 'https://nixpkgs-gha.cachix.org/qrgvz7rpary1wkgh41qpskqgqj3jjc4n.narinfo': HTTP error 502

       response body:

       <html>
       <head><title>502 Bad Gateway</title></head>
```
(How) Can this be restarted?
