From: "jetpham" <jetpham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Thu, 30 Oct 2025 20:18:23 +0000
Message-ID: <456882.c3469935898@nixpkgs.nixlore.dev>
In-Reply-To: <456882@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#issuecomment-3469935898
X-GitHub-Login: jetpham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the [arch64 appimage link](https://downloads.cursor.com/production/45fd70f3fe72037444ba35c9e51ce86a1977ac11/linux/arm64/Cursor-2.0.34-aarch64.AppImage) returns:
```xml
<Error>
	<Code>AccessDenied</Code>
	<Message>Access Denied</Message>
	<RequestId>WQW0M6H61QZB81KX</RequestId>
	<HostId>fpKYVAjB4MjXaojxJBZvWMb3sHOXSDhil/Q7G3nFvm88/sp8V6prfpaaoDQkGoyYQpOxYYi2+x8=</HostId>
</Error>
```
Are we able to still get this to merge somehow for the other targets and leave the arch64 target at the oldest supported version?
