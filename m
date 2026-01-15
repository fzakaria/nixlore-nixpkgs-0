From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Thu, 15 Jan 2026 12:47:53 +0000
Message-ID: <478865.r3661592284@nixpkgs.nixlore.dev>
In-Reply-To: <478865@nixpkgs.nixlore.dev>
References: <478865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478865#pullrequestreview-3661592284
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes:

- I'm getting a `You need to enable JavaScript to run this app.` message in the 'inspect element' sidebar, along with this message in the console:
```
Electron Security Warning (Insecure Content-Security-Policy) This renderer process has either no Content Security
  Policy set or a policy with "unsafe-eval" enabled. This exposes users of
  this app to unnecessary security risks.

For more information and help, consult
https://electronjs.org/docs/tutorial/security.
This warning will not show up
once the app is packaged.
```
- When I start a story and delete it, I get this message: `Something went wrong when deleting a story. Failed to move item to trash.`. The terminal states:
```
Story library path initialized as /home/keenan/Documents/Twine/Stories
Backing up story library to /home/keenan/Documents/Twine/Backups
Backed up story library to /home/keenan/Documents/Twine/Backups/2026-1-15 6-43-4-475
Error while loading user CSS, skipping: ENOENT: no such file or directory, open '/home/keenan/Documents/Twine/user.css'
[52014:0115/064304.897130:ERROR:CONSOLE:1] "Request Autofill.enable failed. {"code":-32601,"message":"'Autofill.enable' wasn't found"}", source: devtools://devtools/bundled/core/protocol_client/protocol_client.js (1)
[52014:0115/064304.897178:ERROR:CONSOLE:1] "Request Autofill.setAddresses failed. {"code":-32601,"message":"'Autofill.setAddresses' wasn't found"}", source: devtools://devtools/bundled/core/protocol_client/protocol_client.js (1)
Trashing /home/keenan/Documents/Twine/Stories/Untitled Story.html
LaunchProcess: failed to execvp:
gio
Error while deleting story: Error: Failed to move item to trash
(node:52014) UnhandledPromiseRejectionWarning: Error: Failed to move item to trash
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:52014) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
```

I've never used twine before, so I'm not sure how valuable my feedback would be from a usage scenario. I made a couple of story points, connected them, etc. Seems fine aside from the above notes.
