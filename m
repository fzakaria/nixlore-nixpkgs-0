From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Include new tailscale-gnome-qs GNOME extension (successor to abandoned version)
Date: Fri, 06 Mar 2026 17:10:07 +0000
Message-ID: <495063.c4012947392@nixpkgs.nixlore.dev>
In-Reply-To: <495063@nixpkgs.nixlore.dev>
References: <495063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495063#issuecomment-4012947392
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following works for me

```json
{
  "uuid": "tailscale-gnome-qs@tailscale-qs.github.io",
  "name": "Tailscale QS",
  "pname": "tailscale-gnome-qs",
  "description": "Add Tailscale to GNOME quick settings. Fork of joaophi/tailscale-gnome-qs with continued maintenance and improvements.\n\nMake sure you set your user as tailscale operator:\nsudo tailscale set --operator=$USER",
  "link": "https://extensions.gnome.org/extension/9193/tailscale-qs/",
  "shell_version_map": {
    "49": {
      "version": "3",
      "sha256": "1ab6khhdrrb7c8a03451hzj9n5k17k28sk9922gzyiznyxkhy69q",
      "metadata": "ewogICJfZ2VuZXJhdGVkIjogIkdlbmVyYXRlZCBieSBTd2VldFRvb3RoLCBkbyBub3QgZWRpdCIsCiAgImRlc2NyaXB0aW9uIjogIkFkZCBUYWlsc2NhbGUgdG8gR05PTUUgcXVpY2sgc2V0dGluZ3MuIEZvcmsgb2Ygam9hb3BoaS90YWlsc2NhbGUtZ25vbWUtcXMgd2l0aCBjb250aW51ZWQgbWFpbnRlbmFuY2UgYW5kIGltcHJvdmVtZW50cy5cblxuTWFrZSBzdXJlIHlvdSBzZXQgeW91ciB1c2VyIGFzIHRhaWxzY2FsZSBvcGVyYXRvcjpcbnN1ZG8gdGFpbHNjYWxlIHNldCAtLW9wZXJhdG9yPSRVU0VSIiwKICAiZ2V0dGV4dC1kb21haW4iOiAidGFpbHNjYWxlLWdub21lLXFzQHRhaWxzY2FsZS1xcy5naXRodWIuaW8iLAogICJuYW1lIjogIlRhaWxzY2FsZSBRUyIsCiAgInNoZWxsLXZlcnNpb24iOiBbCiAgICAiNDUiLAogICAgIjQ2IiwKICAgICI0NyIsCiAgICAiNDgiLAogICAgIjQ5IgogIF0sCiAgInVybCI6ICJodHRwczovL2dpdGh1Yi5jb20vdGFpbHNjYWxlLXFzL3RhaWxzY2FsZS1nbm9tZS1xcyIsCiAgInV1aWQiOiAidGFpbHNjYWxlLWdub21lLXFzQHRhaWxzY2FsZS1xcy5naXRodWIuaW8iLAogICJ2ZXJzaW9uIjogMwp9"
    }
  }
}
```

I think it will be added automatically when someone runs the update-extensions.py script.
