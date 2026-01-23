From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceHighlight: use stable repo for patches
Date: Fri, 23 Jan 2026 12:27:50 +0000
Message-ID: <483034.c3790017059@nixpkgs.nixlore.dev>
In-Reply-To: <483034@nixpkgs.nixlore.dev>
References: <483034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483034#issuecomment-3790017059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Original repo git.savannah.gnu.org is not forwards to new stable repository.

It is:
```
 ➜ curl https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=904949c9026cb772dc93fbe0947a252ef47127f4 -i
HTTP/1.1 302 Moved Temporarily
Server: nginx
Date: Fri, 23 Jan 2026 12:27:33 GMT
Content-Type: text/html
Content-Length: 154
Connection: keep-alive
Location: https://cgit.git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=904949c9026cb772dc93fbe0947a252ef47127f4
X-Frame-Options: DENY
X-Content-Type-Options: nosniff

<html>
<head><title>302 Found</title></head>
<body bgcolor="white">
<center><h1>302 Found</h1></center>
<hr><center>nginx</center>
</body>
</html>
```
