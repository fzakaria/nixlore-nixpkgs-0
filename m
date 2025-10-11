From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-mux-ctrl: fix for CMake 4
Date: Sat, 11 Oct 2025 18:29:01 +0000
Message-ID: <451059.c3393571793@nixpkgs.nixlore.dev>
In-Reply-To: <451059@nixpkgs.nixlore.dev>
References: <451059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451059#issuecomment-3393571793
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repos still there for me:
```
git clone https://git.tizen.org/cgit/tools/testlab/sd-mux
Cloning into 'sd-mux'...
Fetching objects: 295, done.
```
The cgit site seems to be there but my browser keeps trying to force TLS so I havent dug into if thats me or the site's config:
```
$ curl -L  http://git.tizen.org/
<!DOCTYPE html>
<html lang='en'>
<head>
<title>Tizen Project Staging GIT Repositories</title>
<meta name='generator' content='cgit v1.2.3'/>
<meta name='robots' content='index, nofollow'/>
<link rel='stylesheet' type='text/css' href='/cgit-web/cgit.css'/>
<link rel='shortcut icon' href='/favicon.ico'/>
</head>
<body>
<div id='cgit'><table id='header'>
<tr>
<td class='logo' rowspan='2'><a href='/cgit/'><img src='/cgit-web/tizen-pinwheel.png' alt='cgit logo'/></a></td>
<td class='main'>Tizen Project Staging GIT Repositories</td></tr>
<tr><td class='sub'>a fast webinterface for the git dscm</td></tr></table>
<table class='tabs'><tr><td>
<a class='active' href='/cgit/'>index</a></td><td class='form'><form method='get' action='/cgit/'>
<input type='search' name='q' size='10' value=''/>
<input type='submit' value='search'/>
</form></td></tr></table>
...
```
