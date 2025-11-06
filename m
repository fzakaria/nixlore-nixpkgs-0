From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Thu, 06 Nov 2025 08:25:51 +0000
Message-ID: <456882.c3495814447@nixpkgs.nixlore.dev>
In-Reply-To: <456882@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#issuecomment-3495814447
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jetpham the Linux ARM64 AppImage is now available and  2.0.64 has been released!
```bash
curl --silent https://api2.cursor.sh/updates/api/download/stable/linux-arm64/cursor | jq
```
```json
{
  "downloadUrl": "https://downloads.cursor.com/production/25412918da7e74b2686b25d62da1f01cfcd27683/linux/arm64/Cursor-2.0.64-aarch64.AppImage",
  "rehUrl": "https://cursor.blob.core.windows.net/remote-releases/25412918da7e74b2686b25d62da1f01cfcd27680/vscode-reh-linux-arm64.tar.gz",
  "debUrl": "https://downloads.cursor.com/production/25412918da7e74b2686b25d62da1f01cfcd27683/linux/arm64/deb/arm64/deb/cursor_2.0.64_arm64.deb",
  "rpmUrl": "https://downloads.cursor.com/production/25412918da7e74b2686b25d62da1f01cfcd27683/linux/arm64/rpm/aarch64/cursor-2.0.64.el8.aarch64.rpm",
  "version": "2.0.64",
  "commitSha": "25412918da7e74b2686b25d62da1f01cfcd27683"
}
```
```bash
curl --head $(curl --silent https://api2.cursor.sh/updates/api/download/stable/linux-arm64/cursor | jq -r .downloadUrl)
```
```http
HTTP/2 200 
date: Thu, 06 Nov 2025 08:24:07 GMT
content-type: application/octet-stream
content-length: 218020360
cf-ray: 99a331535d73318f-LHR
x-amz-id-2: IQguA7WigpVW35axTzTRpj0ozanO8tM8ZR1M77jXdcIbIEQgPAFu7EJaoIENGICWnPm7wztti6ldCoF9j5nLRX19UO7COB9Q
x-amz-request-id: BH08SN7SEQEP1CN7
last-modified: Thu, 06 Nov 2025 04:50:16 GMT
etag: "adbc5ceaf205bef5d31d487e0edb3fab-42"
x-amz-server-side-encryption: AES256
x-amz-version-id: Vrs6k0kKh6YkJy3jdAzmVSMO44f1UVkO
accept-ranges: bytes
cf-cache-status: DYNAMIC
server: cloudflare
```
